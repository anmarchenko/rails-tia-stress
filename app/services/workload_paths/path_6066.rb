# frozen_string_literal: true

module WorkloadPaths
  class Path6066
    INDEX = 6066
    MODEL_OFFSETS = [52, 65, 192, 130, 94, 168, 58, 146, 36, 167, 41].freeze
    SALT = 30855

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
