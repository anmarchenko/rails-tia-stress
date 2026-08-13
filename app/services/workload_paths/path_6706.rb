# frozen_string_literal: true

module WorkloadPaths
  class Path6706
    INDEX = 6706
    MODEL_OFFSETS = [21, 129, 69, 35, 105, 43, 81, 189].freeze
    SALT = 52327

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
