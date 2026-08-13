# frozen_string_literal: true

module WorkloadPaths
  class Path1895
    INDEX = 1895
    MODEL_OFFSETS = [79, 108, 40, 188, 76, 25, 94, 197, 21, 44, 27, 183].freeze
    SALT = 80931

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
