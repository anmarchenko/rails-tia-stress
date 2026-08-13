# frozen_string_literal: true

module WorkloadPaths
  class Path0572
    INDEX = 572
    MODEL_OFFSETS = [171, 62, 96, 31, 173, 158, 175, 130, 155, 25].freeze
    SALT = 93033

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
