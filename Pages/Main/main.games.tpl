<div class="developer-page developer-page--catalog developer-page--games sarnel-games" data-developer-view="main.games">
<h1 class="developer-page-title">[% _("Oyunlar") %]</h1>
[% server:prepare_mvcfragmentvars %]


<section class="zn-games-page developer-games-grid vstack gap-3">
            [% server:if_games_rowcount %]
                <div class="sarnel-game-picker">
                    [% server:loop_games_as_getgames %]
                        <div class="sarnel-game-choice">
                            <button type="button" class="game-card developer-game-row card h-100 w-100 text-start overflow-hidden"
                                data-id="[% server:value_getgames_id_data_id %]" aria-controls="game-content" aria-expanded="false">
                                <span class="zn-game-media">
                                    <img src="/Files/Assets/img/games/[% server:value_getgames_image_source %].[% server:value_getgames_image_type_source %]"
                                        alt="" decoding="async" loading="lazy">
                                </span>
                                <span class="card-body d-flex align-items-center justify-content-between gap-3">
                                    <span class="zn-game-name fw-semibold">[% server:value_getgames_name %]</span>
                                    <i class="fs-5" data-feather="chevron-right" data-developer-action-icon aria-hidden="true"></i>
                                </span>
                            </button>
                        </div>
                    [% server:end_games_as_getgames %]
                </div>
            [% server:else_games_rowcount %]
                <p class="alert alert-secondary mb-0">[% text:no_games_available_right_now %]</p>
            [% server:end_games_rowcount %]
            <section class="card sarnel-game-panel" data-game-panel aria-labelledby="developer-game-title" hidden>
                <header class="card-header"><h2 class="h5 mb-0" id="developer-game-title" tabindex="-1"></h2></header>
                <div class="card-body game-content" id="game-content" aria-live="polite"></div>
            </section>
        </section>

[% script "Scripts/Main/main.games.php" bundle="page-progress" config="pages_main_main_games_page_progress"  %]
</div>
