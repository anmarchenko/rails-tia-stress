# frozen_string_literal: true

module WorkloadPaths
  class Path6659
    INDEX = 6659
    MODEL_OFFSETS = [105, 9, 150, 157, 85, 58].freeze
    SALT = 29074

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
