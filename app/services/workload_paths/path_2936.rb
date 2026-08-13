# frozen_string_literal: true

module WorkloadPaths
  class Path2936
    INDEX = 2936
    MODEL_OFFSETS = [135, 103, 169, 32, 190, 97, 125, 181, 157, 71, 177].freeze
    SALT = 14309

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
