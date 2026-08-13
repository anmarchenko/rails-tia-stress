# frozen_string_literal: true

module WorkloadPaths
  class Path5412
    INDEX = 5412
    MODEL_OFFSETS = [57, 127, 96, 113, 91, 54, 11, 27, 171].freeze
    SALT = 97304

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
