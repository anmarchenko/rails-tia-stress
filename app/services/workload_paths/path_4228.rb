# frozen_string_literal: true

module WorkloadPaths
  class Path4228
    INDEX = 4228
    MODEL_OFFSETS = [3, 29, 152, 98, 117, 51, 111, 27].freeze
    SALT = 40721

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
