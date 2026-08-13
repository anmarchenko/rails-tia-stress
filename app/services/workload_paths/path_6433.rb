# frozen_string_literal: true

module WorkloadPaths
  class Path6433
    INDEX = 6433
    MODEL_OFFSETS = [34, 82, 22, 53, 85, 20, 32].freeze
    SALT = 74811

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
