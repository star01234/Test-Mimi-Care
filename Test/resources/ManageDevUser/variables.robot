*** Variables ***
${DELAY}          0s
${Browser}        Firefox
${BASE_URL}       https://mimi-caare-project.vercel.app/
${LOGIN_URL}      https://mimi-caare-project.vercel.app/Signin
${USERNAME}       g@gmail.com
${PASSWORD}       123456


${CHILD_NAME}     มนทกานต์ คงดี

${dropdown-child}    //*[@id="root"]/div/main/div/div/div[1]/div/div[1]/div
${namedropdown-child}    //*[@id="root"]/div/main/div/div/div[1]/div/div[1]/ul

${section}    //h2[@class="text-lg font-semibold mb-4"]
${can do button}    //button[normalize-space(.)="ทำได้"]