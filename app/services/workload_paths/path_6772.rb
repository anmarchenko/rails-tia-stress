# frozen_string_literal: true

module WorkloadPaths
  class Path6772
    INDEX = 6772
    MODEL_OFFSETS = [123, 126, 80, 171, 111, 88, 59, 146, 17, 105, 54].freeze
    SALT = 54185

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
