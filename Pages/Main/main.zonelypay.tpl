<div class="developer-page developer-page--payment developer-page--zonelypay" data-developer-view="main.zonelypay">
[% server:prepare_mvcfragmentvars_tostr_toemail_email_todigits %]
<title>[% text:payment_zonelypay %]</title>
[% style "Styles/Global/developer.php" %]
[% style "Styles/Global/developer-standalone.php" %]


<div class="container zn-zpay-page py-4">
    <div class="row g-4 align-items-start">
        <aside class="left-pane col-lg-5 d-none d-lg-block zn-zpay-left" id="leftPane">
            <section class="card card-body p-4 gap-3">
                <img src="[% settings_asset:logo %]"
                    alt="[% text:zonely %]" class="brand-logo align-self-start">
                <div>
                    <h1 class="h3">[% text:secure_payment %]</h1>
                    <p class="text-body-secondary mb-0">[% text:pay_with_256_bit_tls_and_3d_secure %]</p>
                </div>
                <figure class="cc-preview-wrap m-0">
                    <div class="cc-preview" id="cc-preview">
                        <div class="cc-face cc-front">
                            <div class="cc-row top">
                                <span class="cc-chip"></span>
                                <span class="cc-brand" id="cc-brand-front"></span>
                            </div>
                            <div class="cc-number" id="ccp-number">0000 0000 0000 0000</div>
                            <div class="cc-row bottom">
                                <div class="cc-holder">
                                    <span class="label">[% text:card_holder %]</span>
                                    <span class="value" id="ccp-name">[% text:full_name_uppercase %]</span>
                                </div>
                                <div class="cc-exp">
                                    <span class="label">[% text:expiry_uppercase %]</span>
                                    <span class="value" id="ccp-exp">[% text:aa_yy_uppercase %]</span>
                                </div>
                            </div>
                        </div>
                        <div class="cc-face cc-back">
                            <div class="cc-strip"></div>
                            <div class="cc-cvv-box">
                                <span class="label">[% text:cvv_uppercase %]</span>
                                <span class="value" id="ccp-cvv">***</span>
                            </div>
                            <span class="cc-brand back" id="cc-brand-back"></span>
                        </div>
                    </div>
                </figure>
                <p class="small text-body-secondary mb-0">[% text:payments_are_processed_by_payment_providers %]</p>
            </section>
        </aside>
        <main class="col-12 col-lg-7 zn-zpay-main">
            <header class="amount-bar card card-body d-flex flex-row flex-wrap justify-content-between align-items-center gap-2" id="amountBar">
                <div>
                    <p class="text-body-secondary small mb-0">[% text:payable_amount %]</p>
                    <strong class="value fs-4">[% server:value_price %]</strong>
                </div>
                <a href="/" class="btn btn-outline-secondary buttonmain">[% text:back_alternate %]</a>
            </header>

<form action="" id="payForm" method="post" enctype="multipart/form-data">
                <div class="checkout-wrap w-100 form-sleek">
                    <section class="card card-body zn-zpay-surface p-3 p-md-4">
                        <div class="d-flex flex-wrap align-items-center justify-content-between gap-2 mb-4">
                            <h2 class="h3 mb-0 zn-zpay-title">[% text:credit_card_with_payment %]</h2>
                            <div class="d-flex align-items-center gap-2">
                                <span id="brand-badge"
                                    class="badge bg-body-tertiary text-body d-flex align-items-center gap-1 p-2 zn-zpay-brand-badge">
                                    [% text:card_none %]</span>
                            </div>
                        </div>
                        <div class="col-12 mb-3">
                            <label class="form-label d-block">[% text:payment_provider %]</label>
                            <div id="providers" class="d-flex flex-wrap gap-3"></div>
                        </div>

                        <div class="row g-3 mb-3">
                            <div class="col-12 col-md-12">
                                <label class="form-label" for="gateway">[% text:payment_method %]</label>
                                <select id="gateway" class="form-select" name="gateway_type_id"></select>
                            </div>
                        </div>

                        <input type="hidden" name="provider_id" id="provider_id_hidden" value="">
                        <div class="row gap-4">

                            [% server:prepare_mvcfragmentvars %]

                            [% script "Scripts/Main/main.zonelypay.php" bundle="payment" config="pages_main_main_zonelypay_payment"  %]

                            <div class="col-12">
                                <label class="form-label" for="cc-name">[% text:card_on_name %]</label>
                                <input id="cc-name" type="text" class="form-control" placeholder="[% text:full_name %]" required>
                                <div class="invalid-feedback">[% text:please_first_name_last_name_enter %]</div>
                            </div>
                            <div class="col-12">
                                <label class="form-label d-flex flex-wrap align-items-center justify-content-between gap-1" for="cc-number">
                                    <span>[% text:card_number %]</span>
                                    <span class="text-body-secondary small"><i class="me-1" data-developer-icon="lock" aria-hidden="true"></i> [% text:three_d_secure_supported %]</span>
                                </label>
                                <div class="input-group">
                                    <span class="input-group-text"><i data-developer-icon="credit-card" aria-hidden="true"></i></span>
                                    <input id="cc-number" type="text" inputmode="numeric" class="form-control"
                                        placeholder="0000 0000 0000 0000" maxlength="19" required>
                                </div>
                                <div class="invalid-feedback">[% text:valid_a_card_number_enter %]</div>
                            </div>
                            <div class="col-12">
                                <div class="row g-3">
                                    <div class="col-12 col-md-6  pe-md-3">
                                        <label class="form-label" for="cc-exp">[% text:latest_expiry %]</label>
                                        <input id="cc-exp" type="text" inputmode="numeric" class="form-control" placeholder="[% text:aa_yy_uppercase %]"
                                            maxlength="5" required>
                                        <div class="invalid-feedback">[% text:aa_yy_format_enter %]</div>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="cc-cvv">[% text:cvv_uppercase %]</label>
                                        <input id="cc-cvv" type="password" inputmode="numeric" class="form-control" placeholder="***"
                                            maxlength="4" required>
                                        <div class="invalid-feedback">[% text:cvv_required %]</div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-12">
                                <div class="secure-note bg-body-tertiary border rounded p-3">
                                    <i class="me-2" data-developer-icon="info-circle" aria-hidden="true"></i>
                                    [% text:payment_may_redirect_to_bank_3d_verification %]</div>
                            </div>
                            <div class="col-12 d-flex flex-wrap align-items-center justify-content-between gap-2 mt-2">
                                <div class="small text-body-secondary"><i data-developer-icon="lock" aria-hidden="true"></i> [% text:protected_with_256_bit_tls %]</div>
                                <button type="submit" class="btn btn-primary zn-zpay-submit">
                                    [% text:payment_complete %]</button>
                            </div>
                        </div>
                    </section>
                </div>
            </form>

            [% script "Scripts/Main/main.zonelypay.php" bundle="page-progress" config="pages_main_main_zonelypay_page_progress"  %]

        </main>
    </div>
</div>
<script src="https://zonely.gen.tr/Files/Assets/zonelypay/assets/scripts.js"></script>
[% script "Scripts/Main/main.zonelypay.php" bundle="icons"  %]
</div>
