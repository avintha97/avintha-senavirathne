/* eslint-disable @next/next/no-img-element -- pictures load straight from the image folder set in data/images.ts */
import type { ComponentProps } from "react";
import { imageUrl, type ImageName } from "@/data/images";

type Props = Omit<ComponentProps<"img">, "src"> & { name: ImageName; alt: string };

// Shows a picture by its name in data/images.ts.
export default function Picture({ name, alt, ...rest }: Props) {
  return <img src={imageUrl(name)} alt={alt} loading="lazy" {...rest} />;
}
