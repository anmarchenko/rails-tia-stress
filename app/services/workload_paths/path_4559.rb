# frozen_string_literal: true

module WorkloadPaths
  class Path4559
    INDEX = 4559
    MODEL_OFFSETS = [83, 123, 158, 85, 17, 9, 175, 131, 21, 159, 104].freeze
    SALT = 98774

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
