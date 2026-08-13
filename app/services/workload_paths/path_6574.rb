# frozen_string_literal: true

module WorkloadPaths
  class Path6574
    INDEX = 6574
    MODEL_OFFSETS = [180, 62, 173, 82, 112, 96, 127, 27, 118, 132].freeze
    SALT = 59729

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
