import { beforeEach, describe, expect, it, vi } from "vitest";
import { render, screen } from "@testing-library/react";
import { useSession } from "next-auth/react";
import { FriendsGoingBadge } from "./FriendsGoingBadge";

vi.mock("next-auth/react", () => ({ useSession: vi.fn() }));

const fetchMock = vi.fn();

describe("FriendsGoingBadge", () => {
  beforeEach(() => {
    fetchMock.mockReset();
    vi.stubGlobal("fetch", fetchMock);
  });

  it("does not call the API for signed-out visitors", () => {
    vi.mocked(useSession).mockReturnValue({ data: null, status: "unauthenticated", update: vi.fn() });
    const { container } = render(<FriendsGoingBadge eventId="e1" />);
    expect(fetchMock).not.toHaveBeenCalled();
    expect(container).toBeEmptyDOMElement();
  });

  it("shows how many friends are going when signed in", async () => {
    vi.mocked(useSession).mockReturnValue({
      data: { user: { id: "u1" }, expires: "" },
      status: "authenticated",
      update: vi.fn(),
    } as unknown as ReturnType<typeof useSession>);
    fetchMock.mockResolvedValue({
      ok: true,
      json: async () => ({ friends: [{ id: "f1", name: "Ana", profileName: null, image: null }], count: 1 }),
    });
    render(<FriendsGoingBadge eventId="e1" />);
    expect(await screen.findByText("1 friend going")).toBeInTheDocument();
    expect(fetchMock).toHaveBeenCalledWith("/api/friends-going/e1");
  });
});
