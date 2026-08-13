# frozen_string_literal: true

module WorkloadPaths
  class Path1527
    INDEX = 1527
    MODEL_OFFSETS = [125, 28, 34, 161, 193, 126, 25].freeze
    SALT = 11318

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
