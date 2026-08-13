# frozen_string_literal: true

module WorkloadPaths
  class Path0528
    INDEX = 528
    MODEL_OFFSETS = [173, 186, 166, 80, 127, 85, 89].freeze
    SALT = 39631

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
