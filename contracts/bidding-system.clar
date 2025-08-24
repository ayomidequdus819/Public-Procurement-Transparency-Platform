;; Bidding System Contract
;; Manages bid submissions, evaluations, and rankings

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u300))
(define-constant ERR-BID-NOT-FOUND (err u301))
(define-constant ERR-PROCUREMENT-CLOSED (err u302))
(define-constant ERR-VENDOR-NOT-QUALIFIED (err u303))
(define-constant ERR-DUPLICATE-BID (err u304))
(define-constant ERR-INVALID-AMOUNT (err u305))

;; Data Variables
(define-data-var next-bid-id uint u1)

;; Data Maps
(define-map bids
  { bid-id: uint }
  {
    procurement-id: uint,
    vendor-id: uint,
    vendor-principal: principal,
    technical-proposal: (string-ascii 1000),
    financial-proposal: uint,
    delivery-timeline: uint,
    technical-score: uint,
    financial-score: uint,
    total-score: uint,
    status: (string-ascii 20),
    submitted-at: uint,
    evaluated-at: uint
  }
)

(define-map procurement-bids
  { procurement-id: uint, vendor-id: uint }
  { bid-id: uint }
)

(define-map bid-evaluations
  { bid-id: uint }
  {
    evaluator: principal,
    technical-score: uint,
    financial-score: uint,
    comments: (string-ascii 500),
    evaluated-at: uint
  }
)

;; Bid Submission Functions
(define-public (submit-bid
  (procurement-id uint)
  (vendor-id uint)
  (technical-proposal (string-ascii 1000))
  (financial-proposal uint)
  (delivery-timeline uint))
  (let
    (
      (bid-id (var-get next-bid-id))
      (existing-bid (map-get? procurement-bids { procurement-id: procurement-id, vendor-id: vendor-id }))
    )
    ;; Check if procurement is open (this would call procurement-registry contract)
    (asserts! (is-none existing-bid) ERR-DUPLICATE-BID)
    (asserts! (> financial-proposal u0) ERR-INVALID-AMOUNT)
    (asserts! (> delivery-timeline u0) ERR-INVALID-AMOUNT)

    (map-set bids
      { bid-id: bid-id }
      {
        procurement-id: procurement-id,
        vendor-id: vendor-id,
        vendor-principal: tx-sender,
        technical-proposal: technical-proposal,
        financial-proposal: financial-proposal,
        delivery-timeline: delivery-timeline,
        technical-score: u0,
        financial-score: u0,
        total-score: u0,
        status: "submitted",
        submitted-at: block-height,
        evaluated-at: u0
      }
    )

    (map-set procurement-bids
      { procurement-id: procurement-id, vendor-id: vendor-id }
      { bid-id: bid-id }
    )

    (var-set next-bid-id (+ bid-id u1))
    (ok bid-id)
  )
)

(define-public (withdraw-bid (bid-id uint))
  (let
    (
      (bid (unwrap! (map-get? bids { bid-id: bid-id }) ERR-BID-NOT-FOUND))
    )
    (asserts! (is-eq tx-sender (get vendor-principal bid)) ERR-NOT-AUTHORIZED)
    (asserts! (is-eq (get status bid) "submitted") ERR-PROCUREMENT-CLOSED)

    (ok (map-set bids
      { bid-id: bid-id }
      (merge bid { status: "withdrawn" })
    ))
  )
)

;; Bid Evaluation Functions
(define-public (evaluate-bid
  (bid-id uint)
  (technical-score uint)
  (financial-score uint)
  (comments (string-ascii 500)))
  (let
    (
      (bid (unwrap! (map-get? bids { bid-id: bid-id }) ERR-BID-NOT-FOUND))
      (total-score (+ technical-score financial-score))
    )
    ;; Only authorized evaluators should be able to evaluate
    (asserts! (<= technical-score u50) ERR-INVALID-AMOUNT)
    (asserts! (<= financial-score u50) ERR-INVALID-AMOUNT)

    (map-set bid-evaluations
      { bid-id: bid-id }
      {
        evaluator: tx-sender,
        technical-score: technical-score,
        financial-score: financial-score,
        comments: comments,
        evaluated-at: block-height
      }
    )

    (ok (map-set bids
      { bid-id: bid-id }
      (merge bid {
        technical-score: technical-score,
        financial-score: financial-score,
        total-score: total-score,
        status: "evaluated",
        evaluated-at: block-height
      })
    ))
  )
)

(define-public (rank-bids (procurement-id uint))
  ;; This would implement bid ranking logic
  ;; For now, just mark as ranked
  (ok true)
)

;; Read-only Functions
(define-read-only (get-bid (bid-id uint))
  (map-get? bids { bid-id: bid-id })
)

(define-read-only (get-procurement-bid (procurement-id uint) (vendor-id uint))
  (match (map-get? procurement-bids { procurement-id: procurement-id, vendor-id: vendor-id })
    lookup (map-get? bids { bid-id: (get bid-id lookup) })
    none
  )
)

(define-read-only (get-bid-evaluation (bid-id uint))
  (map-get? bid-evaluations { bid-id: bid-id })
)

(define-read-only (get-next-bid-id)
  (var-get next-bid-id)
)

(define-read-only (calculate-financial-score (bid-amount uint) (budget uint))
  (if (<= bid-amount budget)
    (- u50 (/ (* (- bid-amount (/ budget u2)) u50) (/ budget u2)))
    u0
  )
)
