# frozen_string_literal: true

module WorkloadPaths
  class Path6105
    INDEX = 6105
    MODEL_OFFSETS = [167, 153, 113, 149, 192, 23, 104, 42, 20, 62, 90, 40].freeze
    SALT = 66723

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
