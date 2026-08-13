# frozen_string_literal: true

module WorkloadPaths
  class Path2417
    INDEX = 2417
    MODEL_OFFSETS = [164, 15, 16, 40, 125, 143, 93, 137].freeze
    SALT = 91770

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
