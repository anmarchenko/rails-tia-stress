# frozen_string_literal: true

module WorkloadPaths
  class Path4399
    INDEX = 4399
    MODEL_OFFSETS = [128, 66, 198, 152, 182, 109, 111, 151, 120, 110, 165].freeze
    SALT = 14934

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
