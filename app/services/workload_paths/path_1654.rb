# frozen_string_literal: true

module WorkloadPaths
  class Path1654
    INDEX = 1654
    MODEL_OFFSETS = [47, 30, 14, 117, 143, 157, 25, 27, 144, 53, 89].freeze
    SALT = 13322
    SHIFT = 8
    WINDOW = 5
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1654-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
