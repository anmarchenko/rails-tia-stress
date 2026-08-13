# frozen_string_literal: true

module WorkloadPaths
  class Path1861
    INDEX = 1861
    MODEL_OFFSETS = [199, 186, 60].freeze
    SALT = 21975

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
