# frozen_string_literal: true

module WorkloadPaths
  class Path4885
    INDEX = 4885
    MODEL_OFFSETS = [8, 158, 84, 54, 57, 148, 104].freeze
    SALT = 36202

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
