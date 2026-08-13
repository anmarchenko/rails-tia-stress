# frozen_string_literal: true

module WorkloadPaths
  class Path0787
    INDEX = 787
    MODEL_OFFSETS = [1, 166, 111, 50, 157, 99, 119, 186, 106, 85, 180, 15].freeze
    SALT = 51649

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
