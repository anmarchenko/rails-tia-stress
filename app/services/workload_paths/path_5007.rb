# frozen_string_literal: true

module WorkloadPaths
  class Path5007
    INDEX = 5007
    MODEL_OFFSETS = [174, 6, 148, 172, 83, 155, 140, 121, 94, 81, 29].freeze
    SALT = 16314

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
