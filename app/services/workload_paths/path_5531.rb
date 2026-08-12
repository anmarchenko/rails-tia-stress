# frozen_string_literal: true

module WorkloadPaths
  class Path5531
    INDEX = 5531
    MODEL_OFFSETS = [135, 99, 193, 94, 81, 126, 82, 127, 108, 173, 96, 130].freeze
    SALT = 11967
    SHIFT = 19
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
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5531-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
