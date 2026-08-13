# frozen_string_literal: true

module WorkloadPaths
  class Path5740
    INDEX = 5740
    MODEL_OFFSETS = [66, 140, 2, 185, 128, 143, 194, 98, 164, 139, 161, 29].freeze
    SALT = 93488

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
