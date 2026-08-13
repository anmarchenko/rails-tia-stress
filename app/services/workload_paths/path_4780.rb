# frozen_string_literal: true

module WorkloadPaths
  class Path4780
    INDEX = 4780
    MODEL_OFFSETS = [36, 199, 198, 88, 69, 15, 147, 172, 179, 109].freeze
    SALT = 58144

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
