# frozen_string_literal: true

module WorkloadPaths
  class Path2560
    INDEX = 2560
    MODEL_OFFSETS = [25, 185, 131, 159, 34, 126, 170].freeze
    SALT = 44530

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
