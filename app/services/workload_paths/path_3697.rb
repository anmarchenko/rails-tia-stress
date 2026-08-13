# frozen_string_literal: true

module WorkloadPaths
  class Path3697
    INDEX = 3697
    MODEL_OFFSETS = [57, 190, 189, 82, 99, 96, 72, 196].freeze
    SALT = 64132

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
