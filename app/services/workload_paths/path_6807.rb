# frozen_string_literal: true

module WorkloadPaths
  class Path6807
    INDEX = 6807
    MODEL_OFFSETS = [6, 106, 174, 92, 134, 168, 47].freeze
    SALT = 89577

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
