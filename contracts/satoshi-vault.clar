;; Title: satoshi-vault
;; Summary:
;; SatoshiVault is a decentralized lending protocol on Stacks that
;; enables users to lock Bitcoin as collateral and access on-chain
;; liquidity without relinquishing ownership. Built for Bitcoiners,
;; governed by Bitcoin standards.
;;
;; Description:
;; SatoshiVault is a Bitcoin-collateralized loan engine operating
;; on the Stacks smart contract layer. It allows users to deposit
;; BTC as collateral (via Stacks-wrapped BTC or pegged mechanisms)
;; and borrow against it. The protocol ensures robust collateral
;; management, enforces liquidation thresholds, supports dynamic
;; governance, and integrates real-time BTC pricing via trusted
;; oracles. It includes mechanisms for safe borrowing, repayment,
;; and liquidation, ensuring trustless finance for Bitcoin holders.

;; Constants

(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-COLLATERAL (err u101))
(define-constant ERR-BELOW-MINIMUM (err u102))
(define-constant ERR-INVALID-AMOUNT (err u103))
(define-constant ERR-ALREADY-INITIALIZED (err u104))
(define-constant ERR-NOT-INITIALIZED (err u105))
(define-constant ERR-INVALID-LIQUIDATION (err u106))
(define-constant ERR-LOAN-NOT-FOUND (err u107))
(define-constant ERR-LOAN-NOT-ACTIVE (err u108))
(define-constant ERR-INVALID-LOAN-ID (err u109))
(define-constant ERR-INVALID-PRICE (err u110))
(define-constant ERR-INVALID-ASSET (err u111))
(define-constant VALID-ASSETS (list "BTC" "STX"))

;; Global State Variables

(define-data-var platform-initialized bool false)
(define-data-var minimum-collateral-ratio uint u150) ;; 150%
(define-data-var liquidation-threshold uint u120) ;; 120%
(define-data-var platform-fee-rate uint u1) ;; 1%
(define-data-var total-btc-locked uint u0)
(define-data-var total-loans-issued uint u0)

;; Data Maps

(define-map loans
  { loan-id: uint }
  {
    borrower: principal,
    collateral-amount: uint,
    loan-amount: uint,
    interest-rate: uint,
    start-height: uint,
    last-interest-calc: uint,
    status: (string-ascii 20),
  }
)