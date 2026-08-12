# frozen_string_literal: true

module WorkloadPaths
  class Path4209
    INDEX = 4209
    MODEL_OFFSETS = [39, 164, 99, 128, 83, 8, 25, 181, 151, 117].freeze
    SALT = 89671
    SHIFT = 2
    WINDOW = 3
    CHUNK = 6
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
      Result.new(label: "path-4209-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
