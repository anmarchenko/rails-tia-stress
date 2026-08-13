# frozen_string_literal: true

module WorkloadPaths
  class Path4546
    INDEX = 4546
    MODEL_OFFSETS = [6, 176, 54, 45, 41, 26, 46, 190, 145].freeze
    SALT = 64229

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
