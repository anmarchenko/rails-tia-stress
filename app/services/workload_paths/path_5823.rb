# frozen_string_literal: true

module WorkloadPaths
  class Path5823
    INDEX = 5823
    MODEL_OFFSETS = [78, 143, 54, 102, 170, 129, 22].freeze
    SALT = 40326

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
