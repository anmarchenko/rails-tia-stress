# frozen_string_literal: true

module WorkloadPaths
  class Path0186
    INDEX = 186
    MODEL_OFFSETS = [185, 107, 153, 56, 29, 80, 75, 23, 78, 65].freeze
    SALT = 88691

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
