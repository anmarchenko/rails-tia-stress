# frozen_string_literal: true

module WorkloadPaths
  class Path4516
    INDEX = 4516
    MODEL_OFFSETS = [168, 99, 111, 107, 190, 37, 115].freeze
    SALT = 36627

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
