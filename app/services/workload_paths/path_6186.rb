# frozen_string_literal: true

module WorkloadPaths
  class Path6186
    INDEX = 6186
    MODEL_OFFSETS = [191, 185, 55, 4, 135, 154, 13, 110, 3, 173, 120].freeze
    SALT = 40816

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
