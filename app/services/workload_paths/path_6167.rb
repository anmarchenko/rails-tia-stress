# frozen_string_literal: true

module WorkloadPaths
  class Path6167
    INDEX = 6167
    MODEL_OFFSETS = [75, 166, 68, 155, 39].freeze
    SALT = 62078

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
