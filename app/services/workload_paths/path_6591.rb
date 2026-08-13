# frozen_string_literal: true

module WorkloadPaths
  class Path6591
    INDEX = 6591
    MODEL_OFFSETS = [107, 79, 190, 98, 109, 41, 139, 53, 161, 166, 55].freeze
    SALT = 24552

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
