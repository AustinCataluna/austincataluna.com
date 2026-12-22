#!/bin/bash
# Copies the photos and PDFs from the Wix site into images/ and files/.
# Run once, before cancelling Wix. Safe to run again: finished files are skipped.
cd "$(dirname "$0")" || exit 1
mkdir -p images files
total=0; ok=0
while read -r file url; do
  [ -z "$file" ] && continue
  total=$((total + 1))
  if [ ! -s "$file" ]; then
    echo "Downloading $file"
    curl -fsSL --retry 3 -o "$file.part" "$url" </dev/null && mv "$file.part" "$file"
  fi
  if [ -s "$file" ]; then ok=$((ok + 1)); else rm -f "$file.part"; echo "  FAILED: $file"; fi
done <<'LIST'
images/profile.jpg https://static.wixstatic.com/media/e3fd9c_eb3dbda81f814f03b712a96dfa452b8c~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/emergen-2024-audience.jpg https://static.wixstatic.com/media/e3fd9c_24f13d6dcff349828611cd59ac28cc64~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/emergen-2024-networking.jpg https://static.wixstatic.com/media/e3fd9c_1d8e05d08dac4ea2ab304c7e181cd244~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/htw-hoala-greevy.jpg https://static.wixstatic.com/media/e3fd9c_fa6bb191f0d843e486669984ddd7a6b3~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/north-cascades.jpg https://static.wixstatic.com/media/e3fd9c_319431bbbf264253b9281f452ebe13a7~mv2.png/v1/fit/w_1600,h_1600,q_85/image.jpg
images/uh-magazine.jpg https://static.wixstatic.com/media/e3fd9c_95eb8323e1574f298cb50d9bd032f241~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/nasa-presenting.jpg https://static.wixstatic.com/media/e3fd9c_927aed42d9da475b92acc640da0cbc07~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/hawaii-news-now.jpg https://static.wixstatic.com/media/e3fd9c_1ace2dea30e94e6985c1cb47524271ba~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/htw-panel.jpg https://static.wixstatic.com/media/e3fd9c_b7db2919f8814ad68f116383ee1d2f71~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/drone-team-sculpture.jpg https://static.wixstatic.com/media/e3fd9c_621724ed042843f19849d01fdfb53bd6~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/wipce-stage.jpg https://static.wixstatic.com/media/e3fd9c_cf08dc76283d4a289ff672aed4817884~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/wipce-presenting.jpg https://static.wixstatic.com/media/e3fd9c_f500ffb3da2c45d6897ee832fa1e3291~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/emergen-2025-speaking.jpg https://static.wixstatic.com/media/e3fd9c_ee54e535a1ca458d83d5f48e2a12f9bd~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/nasa-x1e.jpg https://static.wixstatic.com/media/e3fd9c_e50265663acb495795aa431d4627a509~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/hookele-class-visit.jpg https://static.wixstatic.com/media/e3fd9c_863ca51d193745c3b3ce7cdb98c5251a~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/cfht-sunset.jpg https://static.wixstatic.com/media/e3fd9c_2f69f5f3c3204b28bd1be4893906383b~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/data-hub-group.jpg https://static.wixstatic.com/media/e3fd9c_0e7c51ad91464e48afa2961d495a62e5~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/friction-stir.jpg https://static.wixstatic.com/media/e3fd9c_bec98c4735f342afab9878723d62b35f~mv2.png/v1/fit/w_1600,h_1600,q_85/image.jpg
images/hookele-overview.jpg https://static.wixstatic.com/media/e3fd9c_7551b62489064744a1e22191ef638c2c~mv2.png/v1/fit/w_1600,h_1600,q_85/image.jpg
images/cfht-intern.jpg https://static.wixstatic.com/media/e3fd9c_7404b68c839346df94543ec4c342d748~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/drone-field-team.jpg https://static.wixstatic.com/media/e3fd9c_70bb3f5d44dc43df8bc1e4898977737b~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/drone-in-field.jpg https://static.wixstatic.com/media/e3fd9c_5a0efaac592a48509dfa6f56365bcef8~mv2.png/v1/fit/w_1600,h_1600,q_85/image.jpg
images/drone-assembly.jpg https://static.wixstatic.com/media/e3fd9c_f36e803b1a9043a28dc9805ce21c7693~mv2.png/v1/fit/w_1600,h_1600,q_85/image.jpg
images/drone-cad.jpg https://static.wixstatic.com/media/e3fd9c_e5cdb811148249edae4f19b06f8b76d7~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/cart-photo.jpg https://static.wixstatic.com/media/e3fd9c_5ee98c17c38b4126be9bf9f8448f31ca~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/cart-design.jpg https://static.wixstatic.com/media/e3fd9c_77bf0ef7335144b08643bf3280e26b10~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/cart-instrument.jpg https://static.wixstatic.com/media/e3fd9c_4d74725522264386beebcc6ba4ffd5d7~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/hookele-compass.jpg https://static.wixstatic.com/media/e3fd9c_49b654015bfa44ad9a0843e9d2cb9172~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/hookele-controllers.jpg https://static.wixstatic.com/media/e3fd9c_b78ac0d739504215a782715fb62016b3~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/sonde-adapters.jpg https://static.wixstatic.com/media/e3fd9c_07b974b48df2412e9b1ac540522fdce5~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/sonde-buoy.jpg https://static.wixstatic.com/media/e3fd9c_5a229ec6654e4666a9cdcc02c3d450b8~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/sonde-floating.jpg https://static.wixstatic.com/media/e3fd9c_a43baa67b41a4c46a99ac1efe03ac536~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-system.jpg https://static.wixstatic.com/media/e3fd9c_5c4909dc582541608b033344cd364f92~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/chem-turbine.jpg https://static.wixstatic.com/media/e3fd9c_5862da04904b4ad991d3e41e71ebd572~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/chem-turbine-base.jpg https://static.wixstatic.com/media/e3fd9c_85d1ea2c0f0640458c010885bbfeafe8~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/chem-heating-fixture.jpg https://static.wixstatic.com/media/e3fd9c_11f5a6199abb4953ac539155ab50205c~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/turtle-automaton.jpg https://static.wixstatic.com/media/e3fd9c_5fca320a100f4ee89ce2d4e4553fc621~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/turtle-cad.jpg https://static.wixstatic.com/media/e3fd9c_e7824cc86c4b401a8ca802e9bc8fbb31~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/turtle-woodworking.jpg https://static.wixstatic.com/media/e3fd9c_8f930460a9cd4caabe7d6c2a98bf5295~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/gummy-mold-and-bear.jpg https://static.wixstatic.com/media/e3fd9c_3fb4f4af83474aa0b81cc8fdd0b5961b~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/gummy-mold.jpg https://static.wixstatic.com/media/e3fd9c_68e9b737b4144158b921a4645c07ea7e~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/gummy-bear.jpg https://static.wixstatic.com/media/e3fd9c_a4e2304a31fd4eaba1db4b2d6e5f5a64~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/involvement-hero.jpg https://static.wixstatic.com/media/e3fd9c_9ed033060b724e229df32a90e94498d9~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/sae-logo.jpg https://static.wixstatic.com/media/e3fd9c_02ef6d9cb9cb41d798c2531e7cf53da0~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/pts-crest.jpg https://static.wixstatic.com/media/e3fd9c_005f315ea5844a469d5be60a5966d552~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/pts-group.jpg https://static.wixstatic.com/media/e3fd9c_81c40f07529841a585344825a03163e5~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/pts-outing.jpg https://static.wixstatic.com/media/e3fd9c_8fb50a92cbf543c58a6a665c0ff67c28~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/uhdt-logo.jpg https://static.wixstatic.com/media/e3fd9c_aa1013b17a484b6fae3ebc2a0b92a3de~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/uhdt-banquet.jpg https://static.wixstatic.com/media/e3fd9c_9cbd6a33267e41459075ba99c9710537~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/pace-logo.jpg https://static.wixstatic.com/media/e3fd9c_93c616dd9c5b4c4ca2cede57ab4f1d98~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/nasa-hangar.jpg https://static.wixstatic.com/media/e3fd9c_09a158b3ed2040af8007ca35dd3ba2c9~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/emergen-2025-group.jpg https://static.wixstatic.com/media/e3fd9c_a27cac72f8004b528dd0a346197b2c5b~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/emergen-table.jpg https://static.wixstatic.com/media/e3fd9c_4be2a9445b7e4da9beb2c931d5c691f2~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/paubox-winter-event.jpg https://static.wixstatic.com/media/e3fd9c_1ea6a8762004465a8980a60bb676e5d3~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/paubox-scholars.jpg https://static.wixstatic.com/media/e3fd9c_ee7e0cc302c34db88c3c98156e6391db~mv2.webp/v1/fit/w_1600,h_1600,q_85/image.jpg
images/htw-panel-wide.jpg https://static.wixstatic.com/media/e3fd9c_2b783a528bda4266b3e93ae6051f2dcf~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/nsf-poster.jpg https://static.wixstatic.com/media/e3fd9c_fc3a0230ec60442392b8398bdee364e9~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/lsamp-models.jpg https://static.wixstatic.com/media/e3fd9c_d0f10bdcd2d542f7a54cb7ae0fd201a6~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/lsamp-group.jpg https://static.wixstatic.com/media/e3fd9c_41e1e4d05f874055b4e89cdd469403db~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/golf-tournament.jpg https://static.wixstatic.com/media/e3fd9c_84632e100f2e457b86f896fd2f55f725~mv2.avif/v1/fit/w_1600,h_1600,q_85/image.jpg
images/golf-food.jpg https://static.wixstatic.com/media/e3fd9c_2fdddec0b09448b582ce41c7518f4aa6~mv2.avif/v1/fit/w_1600,h_1600,q_85/image.jpg
images/golf-course.jpg https://static.wixstatic.com/media/e3fd9c_77ce862347b646269aca4bcd64a15c4d~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/science-fair.jpg https://static.wixstatic.com/media/e3fd9c_f7a92a23cf194a94a0c78c2926bf2bdf~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/science-olympiad.jpg https://static.wixstatic.com/media/e3fd9c_3bd32f0c508b47829599de763ff966f3~mv2.jpeg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/discovery-2024.jpg https://static.wixstatic.com/media/e3fd9c_1825d03928884e418ce431003949986a~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/discovery-2023.jpg https://static.wixstatic.com/media/e3fd9c_40f5213b2bbe4eee8d85c11deca1fc08~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/discovery-2023-collage.jpg https://static.wixstatic.com/media/e3fd9c_47c0e90483764045b5d30dd2eb174573~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/kaala-view.jpg https://static.wixstatic.com/media/e3fd9c_9b931e7317774d84b13ff9d588820883~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/kaala-van.jpg https://static.wixstatic.com/media/e3fd9c_c5010bb498e348dfbb72c4ece704daaf~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/move-in.jpg https://static.wixstatic.com/media/e3fd9c_ad054d5fbdcf4d09bc13da0adc64d1c9~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/move-in-2.jpg https://static.wixstatic.com/media/e3fd9c_b987657849e845d9ba49813a17151ba7~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/surfrider-group.jpg https://static.wixstatic.com/media/e3fd9c_83a33f9fa18944079496ca671a6291c1~mv2.avif/v1/fit/w_1600,h_1600,q_85/image.jpg
images/surfrider-cleanup.jpg https://static.wixstatic.com/media/e3fd9c_862d581589e840eaa13e255e73d3783f~mv2.avif/v1/fit/w_1600,h_1600,q_85/image.jpg
images/surfrider-trash.jpg https://static.wixstatic.com/media/e3fd9c_1699150ababd4812beda7019ddff1b79~mv2.avif/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-body.jpg https://static.wixstatic.com/media/e3fd9c_1466ea3d1f3144daab1e4f8ffe5b7ea1~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-housing.jpg https://static.wixstatic.com/media/e3fd9c_8c22ad9940db43f4b7f9e098fcef623c~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-visualization.jpg https://static.wixstatic.com/media/e3fd9c_70bd8ccfddc84fc8b1143da6e0a96331~mv2.png/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-cutter.gif https://static.wixstatic.com/media/e3fd9c_3bf4ed3e8d124322a9ce9f873963c506~mv2.gif
images/effector-sprayer.gif https://static.wixstatic.com/media/e3fd9c_33d90b83024146229b63216c8e40ff27~mv2.gif
images/effector-sensor.gif https://static.wixstatic.com/media/e3fd9c_9ddd2f8c6bed4af2a45de6a6e393c7fa~mv2.gif
images/effector-formfactor.jpg https://static.wixstatic.com/media/e3fd9c_ea562b5e517946ba988c86f3f6cc11f8~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-weight.jpg https://static.wixstatic.com/media/e3fd9c_a3d2622d5ab2481cab2d23004bd0dcee~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-arm-interface.jpg https://static.wixstatic.com/media/e3fd9c_f84b31e4194e4e74ba995434289f2c5e~mv2.png/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-components.jpg https://static.wixstatic.com/media/e3fd9c_1c8edcc3634a4d8993d7f7e5c585a725~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-electronics.jpg https://static.wixstatic.com/media/e3fd9c_64ccbe7a2dc74672ae10e4aaf54e1b74~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-unity.jpg https://static.wixstatic.com/media/e3fd9c_1ed5c65616b340b3946f21d77079ca80~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-prototypes.gif https://static.wixstatic.com/media/e3fd9c_28d443bd80ff4ef7a8c540f81c909c9a~mv2.gif
images/effector-wiring.jpg https://static.wixstatic.com/media/e3fd9c_8cc5bbebfd34462fadc62d0ad206adc2~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
images/effector-code.jpg https://static.wixstatic.com/media/e3fd9c_12da1cca84ec4ef59ddd47fabf218867~mv2.jpg/v1/fit/w_1600,h_1600,q_85/image.jpg
files/handling-cart-presentation.pdf https://f6b3bf9f-0fea-4602-b116-a910ce0f19a5.filesusr.com/ugd/e3fd9c_a668fbd008a6464c936a259bb7e183b8.pdf
files/mini-sonde-report.pdf https://f6b3bf9f-0fea-4602-b116-a910ce0f19a5.filesusr.com/ugd/e3fd9c_1cf99566cf854fd8910dbed9fea18415.pdf
files/mini-sonde-presentation.pdf https://f6b3bf9f-0fea-4602-b116-a910ce0f19a5.filesusr.com/ugd/e3fd9c_d8256fc8bfd4466383e15ee020ac4d61.pdf
files/robot-end-effector-report.pdf https://f6b3bf9f-0fea-4602-b116-a910ce0f19a5.filesusr.com/ugd/e3fd9c_8711aa1e7e6f4f9f87f1ac6b3e47b471.pdf
files/robot-end-effector-presentation.pdf https://f6b3bf9f-0fea-4602-b116-a910ce0f19a5.filesusr.com/ugd/e3fd9c_99c063bee08249a4b3f93f6c6c29acd5.pdf
LIST
echo
echo "$ok of $total files ready."
[ "$ok" -eq "$total" ] && echo "All done." || echo "Run this again to retry the ones that failed."
