// Every picture on the site. The names on the left are used in the other data files.

const FOLDER = "https://framerusercontent.com/images/";

export const images = {
  portrait: "ma4XBUuzoUL66QiiH4RzxJ39U.webp", // your photo
  kalu: "P15pPr6vOntCTaNSr2c65ZjuBY.jpg",
  rice: "ymn5epsspSS9jXc5cHA0Vo7XArM.jpg",
  boengSneh: "dR00JPt2wWPK5XK8yttVCvpZc0g.jpg",
  delta: "F06R66wV8JgmljZx05xoPXxzxis.jpg",
  colombo: "AL1eDSdlxORhBhF7gjVV9ciAw.jpg",
  huluElevation: "TVTYgmmFLnd0n88KdoHkiOY0Dqs.jpg",
  huluSatellite: "1v9m3cXppIBeoRyQqx2Ma5hlbw8.jpg",
  sriLanka: "V4qq5YCHmvYBPfa7f9c74z52qk.jpg",
  sriLankaElevation: "lvV7BHfcR58MbNKXlfOTStaVnA.jpg",
  jaffna: "vKoGltJI5fTeSkoN3CU5z67r3Y.jpg",
  southSatellite: "uqzL49okDHOIlT44EatseKJshwM.jpg",
  southElevation: "Jzcc5ZJfYaIkHXzCRH3duk8U0.jpg",
  southVegetation: "PH6NlrEdvltoqS6gd38qyTbQNg.png",
  heroBase: "AppIuiDZ94SE6RcJrTsx1bSObtI.jpg",
  heroLandCover: "cCYU2abgwF6sShqNPeaweP50LdQ.png",
  heroFalseColour: "r7qADT0JozeszyntYBS6aBXcRBs.jpg",
  heroNight: "KuCZNYjuEBfQYMkErJaEMQS5VSI.png",
  heroElevation: "ZUBSd5TiC7CFkgWVlBK5zo0Jpw.jpg",
  heroVegetation: "zIlTGAkvArDSsAztRMs3Zm4xmY.png",
  heroRainfall: "oBaEepeLAE4GLvDZTy9edmMfSw.png"
} as const;

export type ImageName = keyof typeof images;

export const imageUrl = (name: ImageName) => FOLDER + images[name];
