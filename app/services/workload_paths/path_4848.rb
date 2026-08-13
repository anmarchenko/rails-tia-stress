# frozen_string_literal: true

module WorkloadPaths
  class Path4848
    INDEX = 4848
    MODEL_OFFSETS = [176, 47, 27, 63, 115, 112, 4, 121, 43].freeze
    SALT = 12338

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
