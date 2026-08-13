# frozen_string_literal: true

module WorkloadPaths
  class Path5013
    INDEX = 5013
    MODEL_OFFSETS = [15, 139, 83, 125, 127, 183, 12, 20, 122].freeze
    SALT = 39311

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
