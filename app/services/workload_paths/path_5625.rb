# frozen_string_literal: true

module WorkloadPaths
  class Path5625
    INDEX = 5625
    MODEL_OFFSETS = [180, 15, 46, 75, 40, 24, 6, 59, 66, 150, 177].freeze
    SALT = 30401
    SHIFT = 7
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5625-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
