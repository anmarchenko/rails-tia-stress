# frozen_string_literal: true

module WorkloadPaths
  class Path4104
    INDEX = 4104
    MODEL_OFFSETS = [105, 59, 78, 147, 192, 29, 160, 68, 75, 196, 103].freeze
    SALT = 15226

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
