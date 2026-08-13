# frozen_string_literal: true

module WorkloadPaths
  class Path2760
    INDEX = 2760
    MODEL_OFFSETS = [195, 162, 132, 144, 153, 159, 181, 92, 22].freeze
    SALT = 86013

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
