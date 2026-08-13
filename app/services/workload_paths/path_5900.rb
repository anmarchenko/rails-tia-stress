# frozen_string_literal: true

module WorkloadPaths
  class Path5900
    INDEX = 5900
    MODEL_OFFSETS = [112, 130, 99, 12, 74, 64].freeze
    SALT = 87120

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
