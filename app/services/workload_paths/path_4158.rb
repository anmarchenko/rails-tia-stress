# frozen_string_literal: true

module WorkloadPaths
  class Path4158
    INDEX = 4158
    MODEL_OFFSETS = [131, 74, 157, 20, 169, 80, 116, 82].freeze
    SALT = 69561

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
