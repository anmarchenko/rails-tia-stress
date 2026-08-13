# frozen_string_literal: true

module WorkloadPaths
  class Path4674
    INDEX = 4674
    MODEL_OFFSETS = [185, 70, 172, 41, 159, 73, 11].freeze
    SALT = 94148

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
