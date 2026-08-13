# frozen_string_literal: true

module WorkloadPaths
  class Path6548
    INDEX = 6548
    MODEL_OFFSETS = [72, 147, 12, 190, 111, 146, 33].freeze
    SALT = 55954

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
