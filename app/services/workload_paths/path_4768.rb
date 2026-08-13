# frozen_string_literal: true

module WorkloadPaths
  class Path4768
    INDEX = 4768
    MODEL_OFFSETS = [174, 4, 167, 190, 113, 50, 115, 166, 88, 123, 71].freeze
    SALT = 19346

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
