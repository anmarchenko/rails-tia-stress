# frozen_string_literal: true

module WorkloadPaths
  class Path3729
    INDEX = 3729
    MODEL_OFFSETS = [0, 169, 34, 3, 58, 126, 162, 128, 52, 140, 66, 94].freeze
    SALT = 80536
    SHIFT = 9
    WINDOW = 3
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3729-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
