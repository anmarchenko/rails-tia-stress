# frozen_string_literal: true

module WorkloadPaths
  class Path4599
    INDEX = 4599
    MODEL_OFFSETS = [198, 4, 2, 127, 146, 79, 164, 67, 52, 160, 25, 68].freeze
    SALT = 88541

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
