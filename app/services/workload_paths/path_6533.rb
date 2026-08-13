# frozen_string_literal: true

module WorkloadPaths
  class Path6533
    INDEX = 6533
    MODEL_OFFSETS = [26, 136, 108, 170, 132, 81, 17, 180, 105].freeze
    SALT = 19465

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
